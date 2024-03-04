From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subtitlecomposer: init at 0.8.0
Date: Mon, 04 Mar 2024 23:25:45 +0000
Message-ID: <273272.rc1511923428@nixpkgs.nixlore.dev>
In-Reply-To: <273272.patch.bcc708ed6ec9@nixpkgs.nixlore.dev>
References: <273272@nixpkgs.nixlore.dev> <273272.patch.bcc708ed6ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273272#discussion_r1511923428
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtitlecomposer/package.nix b/pkgs/by-name/su/subtitlecomposer/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      An open source text-based subtitle editor that supports basic and
> +      advanced editing operations, aiming to become an improved version of
> +      Subtitle Workshop for every platform supported by Plasma Frameworks.
> +    '';
> +    changelog = "https://invent.kde.org/multimedia/subtitlecomposer/-/blob/master/ChangeLog";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ kugland ];
> +    mainProgram = "subtitlecomposer";

```suggestion
    mainProgram = "subtitlecomposer";
    platforms = with platforms; linux ++ freebsd ++ windows;
```

Oh, I missed this earlier - upstream [only builds for linux, freebsd, and windows](https://invent.kde.org/multimedia/subtitlecomposer/-/blob/master/.gitlab-ci.yml?ref_type=heads)

i.e. `meta.platforms` should be set accordingly here

Sorry for the extra churn :grimacing:
