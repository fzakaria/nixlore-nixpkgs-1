From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime: rename to wakatime-cli
Date: Sun, 02 Jun 2024 11:49:46 +0000
Message-ID: <315913.rc1623393427@nixpkgs.nixlore.dev>
In-Reply-To: <315913.patch.1d5618e0ec22@nixpkgs.nixlore.dev>
References: <315913@nixpkgs.nixlore.dev> <315913.patch.1d5618e0ec22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315913#discussion_r1623393427
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/wakatime-fish.nix b/pkgs/shells/fish/plugins/wakatime-fish.nix
> @@ -17,8 +17,8 @@ buildFishPlugin rec {
>  
>    preFixup = ''
>      substituteInPlace $out/share/fish/vendor_conf.d/wakatime.fish \
> -      --replace "if type -p wakatime" "if type -p ${lib.getExe wakatime}" \
> -      --replace "(type -p wakatime)" "${lib.getExe wakatime}"
> +      --replace "if type -p wakatime-cli" "if type -p ${lib.getExe wakatime-cli}" \
> +      --replace "(type -p wakatime-cli)" "${lib.getExe wakatime-cli}"

```suggestion
      --replace-fail "if type -p wakatime-cli" "if type -p ${lib.getExe wakatime-cli}" \
      --replace-fail "(type -p wakatime-cli)" "${lib.getExe wakatime-cli}"
```
