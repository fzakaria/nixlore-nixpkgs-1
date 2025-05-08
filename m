From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_10
Date: Thu, 08 May 2025 14:51:25 +0000
Message-ID: <403985.c2863338895@nixpkgs.nixlore.dev>
In-Reply-To: <403985@nixpkgs.nixlore.dev>
References: <403985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403985#issuecomment-2863338895
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Linux Kernel v5.10 for aarch64 seems unaffected](https://hydra.nixos.org/build/296172797), so it might be a viable workaround to disable OF_OVERLAY only for v5.10 and only on x86_64.

Ah, in that case, yeah, I don't think anyone will mind if we turn this off.

> In my case: I'm using hardware that is not supported by newer kernels.

Ouch... :(

Anyway, I had a closer look and it looks like a real bug (or at least change of behavior I can't justify) in pahole, but I don't understand enough so I'll reach out to upstream to sort this out tomorrow-ish (already spent way too long on this tonight)

specifically, this chunk of the bad commit you identified:
```
@@ -1330,6 +1363,8 @@ static int btf_encoder__collect_function(struct btf_encoder *encoder, GElf_Sym *
 
                encoder->functions.suffix_cnt++;
                encoder->functions.entries[encoder->functions.cnt].prefixlen = suffix - name;
+       } else {
+               encoder->functions.entries[encoder->functions.cnt].prefixlen = strlen(name);
        }
        encoder->functions.cnt++;
        return 0;
```
doesn't look like it has anything to do with the task at hand, but makes the lookup for filp_open fail here:
```
int btf_encoder__encode_cu(struct btf_encoder *encoder, struct cu *cu, struct conf_load *conf_load)
...
        cu__for_each_function(cu, core_id, fn) {
...
                        /* prefer exact function name match... */
                        func = btf_encoder__find_function(encoder, name, 0);
```
because that looks for something with `prefixlen = 0` (last argument), so the new version no longer finds the function and drops it from BTF output.

Removing just this chunk make pahole output a btfid for `filp_close`... at the cost of losing a few others (bpf_lsm_bpf an similar), and I need to keep looking at why :|

OTOH, I also found that linux made that "unresolved symbol" error of resolve_btfid a warning in https://git.kernel.org/linus/5aad03685185b5133a28e1ee1d4e98d3fd3642a3 (included in 5.15), so just ignoring the warning is also possible...

At this point we have a couple of ways forward so this is mostly curiosity that's keeping me going (I'm not actually involved in pahole development), but I'll keep poking a bit more, ask upstream and report back in a few days probably.
