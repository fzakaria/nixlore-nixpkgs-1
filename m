From: "hannesg" <hannesg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Sat, 13 Jan 2024 22:28:44 +0000
Message-ID: <277642.c1890783714@nixpkgs.nixlore.dev>
In-Reply-To: <277642@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#issuecomment-1890783714
X-GitHub-Login: hannesg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Enzime, Hi @roberth 

I just tested the change with my nixos server and I observed a regression. When using `--build-host` and flakes, nixos-rebuild fails with a weird error. I added +x logging to bash and found that `pathToConfig` ( [here](https://github.com/NixOS/nixpkgs/blob/ea3179cf3b5362811bc40137430864f66c685237/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L677) ) is set to the tty output of ssh which is in my case:

```
'warning: you did not specify '\''--add-root'\''; the result might be removed by the garbage collector
'nix/store/ph132c4ihigcfyi86pwlmn4q12qmwyz7-nixos-system-granogayo-24.05.20240113.e0d20bf
```

All subsequent commands then fail with weird errors. Reverting https://github.com/NixOS/nixpkgs/pull/277642/commits/09fd207cb8a6a1e654cdc9dc49610ebd456fe05d fixes the issue.
