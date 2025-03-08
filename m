From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openeb: init at 5.1.0
Date: Sat, 08 Mar 2025 21:29:53 +0000
Message-ID: <383974.rc1986158442@nixpkgs.nixlore.dev>
In-Reply-To: <383974.patch.e539d835029a@nixpkgs.nixlore.dev>
References: <383974@nixpkgs.nixlore.dev> <383974.patch.e539d835029a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383974#discussion_r1986158442
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openeb/package.nix b/pkgs/by-name/op/openeb/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Open source SDK to create applications leveraging event-based vision hardware equipment";
> +    maintainers = with maintainers; [ gebner ];
> +    platforms = platforms.unix;
> +    license = licenses.asl20;
> +    homepage = "https://www.prophesee.ai/metavision-sdk-pro/";
> +  };

Avoid the `meta = with lib; {` pattern
```suggestion
  meta = {
    description = "Open source SDK to create applications leveraging event-based vision hardware equipment";
    maintainers = with lib.maintainers; [ gebner ];
    platforms = lib.platforms.unix;
    license = lib.licenses.asl20;
    homepage = "https://www.prophesee.ai/metavision-sdk-pro/";
  };
```
