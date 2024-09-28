From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Sat, 28 Sep 2024 19:22:49 +0000
Message-ID: <345140.c2380871755@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#issuecomment-2380871755
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice! I actually abandoned building it from source as the process is really convoluted. I then went back to trying to patch the deb, but went with an FHS: https://github.com/b-rodrigues/nixpkgs/blob/positron/pkgs/by-name/po/positron/package.nix

however, I couldn't get it to work either... so I'm really happy to see that someone was able to get it to work!

However, the current expression doesn't seem to work on non-nixos linux. I'm trying (after checking out your branch):

```
nix-shell -I nixpkgs=. -p R positron
```

and when trying to launch positron:

```
bash: positron: command not found
```

perhaps you need to `ln -s $out/share/positron/positron $out/bin/positron` as well? I've added this (by first `mkdir $out/bin`) and now it does start.

btw, I've also built ark: https://github.com/b-rodrigues/nixpkgs/blob/5abced36a16f47f25cf00d210da88be4b8123711/pkgs/by-name/po/posit-ark/package.nix

but I don't think that would be needed here?
