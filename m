From: "erikeah" <erikeah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamp: init at 0.2.1
Date: Thu, 10 Oct 2024 08:55:32 +0000
Message-ID: <347089.c2404503436@nixpkgs.nixlore.dev>
In-Reply-To: <347089@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089#issuecomment-2404503436
X-GitHub-Login: erikeah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu , The existence of kamp-connect is indeed part of the feature, because `kamp init` writes to stdout the needed configuration to allow `kamp-connect` command to be available in kakoune.

If you would like to go further you could create `~/.config/kak/kakrc`file with this config:

```
eval %sh{kamp init}
```

Checkout the branch and execute:
1. `nix shell .#kamp .#kakoune .#fzf .#bat`
2. `kak`
3. `:e flake.nix`
4. `:e README.md`
5. `:kamp-connect terminal kamp-buffers # This will spot another terminal with fzf which will allow you to choose between currently open buffers.`
6. Select one buffer (Navigate with C-n  and C-p and hit Enter to choose)
7. The selected buffer must be visible in kakoune now.
