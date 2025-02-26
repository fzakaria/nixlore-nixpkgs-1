From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n-m3u8dl-re: init at 0.3.0-beta
Date: Wed, 26 Feb 2025 19:41:30 +0000
Message-ID: <384692.rc1972272942@nixpkgs.nixlore.dev>
In-Reply-To: <384692.patch.16957e130a20@nixpkgs.nixlore.dev>
References: <384692@nixpkgs.nixlore.dev> <384692.patch.16957e130a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384692#discussion_r1972272942
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n-/n-m3u8dl-re/package.nix b/pkgs/by-name/n-/n-m3u8dl-re/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  executables = [ "N_m3u8DL-RE" ];
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_9_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_9_0;
> +
> +  postFixup = ''
> +    ln -s $out/bin/{N_m3u8DL-RE,n-m3u8dl-re}

Non-blocking, but this is a little easier for me to read:

```suggestion
    ln -s $out/bin/N_m3u8DL-RE $out/bin/n-m3u8dl-re
```
