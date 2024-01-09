From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: init at 4.2.1
Date: Tue, 09 Jan 2024 10:44:14 +0000
Message-ID: <277646.rc1445925820@nixpkgs.nixlore.dev>
In-Reply-To: <277646.rc1445511103@nixpkgs.nixlore.dev>
References: <277646@nixpkgs.nixlore.dev> <277646.rc1445511103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277646#discussion_r1445925820
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  meta = {
> +    description = "Multipurpose standalone and web-based DICOM viewer with a highly modular architecture";
> +    homepage = "https://weasis.org";
> +    # Using changelog from releases as it is more accurate
> +    changelog = "https://github.com/nroduit/Weasis/releases/tag/v${version}";
> +    license = with lib.licenses; [ asl20 epl20 ];
> +    maintainers = [ lib.maintainers.wolfangaukang ];
> +    platforms = [ "x86_64-linux" ];

BTW, a cool trick when you want to support only those platforms you declare in the `platform` attrset:

```suggestion
    platforms = lib.attrNames platform;
```

You will need to remove the `throwSystem` part and move the `${stdenv.system}` part later (maybe a separate variable inside `let`), but there is no problem because the meta validation will automatically throw it for you (also throwing system is discouraged because this means we can't eval in foreigner systems).
