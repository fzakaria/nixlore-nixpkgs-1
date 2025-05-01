From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-linguist: init at 9.1.0
Date: Thu, 01 May 2025 16:51:54 +0000
Message-ID: <402831.rc2070505632@nixpkgs.nixlore.dev>
In-Reply-To: <402831.patch.da898c72cd82@nixpkgs.nixlore.dev>
References: <402831@nixpkgs.nixlore.dev> <402831.patch.da898c72cd82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402831#discussion_r2070505632
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-linguist/package.nix b/pkgs/by-name/gi/github-linguist/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      --set GEM_PATH "${deps}/lib/ruby/gems/${ruby.version.libDir}"
> +  '';
> +
> +  passthru = {
> +    inherit ruby deps;
> +  };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
remove with lib; as it increases eval times.
