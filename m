From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapzap: init at 4.5.5.2
Date: Fri, 08 Dec 2023 20:03:49 +0000
Message-ID: <268553.rc1420980669@nixpkgs.nixlore.dev>
In-Reply-To: <268553.patch.4ecb17e4cf84@nixpkgs.nixlore.dev>
References: <268553@nixpkgs.nixlore.dev> <268553.patch.4ecb17e4cf84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268553#discussion_r1420980669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  prePatch = "export HOME=$(mktemp -d)";
> +
> +  postInstall = ''
> +    install -Dm555 share/applications/com.rtosta.zapzap.desktop -t $out/share/applications/
> +    install -Dm555 share/icons/com.rtosta.zapzap.svg -t $out/share/icons/hicolor/scalable/
> +  '';
> +

```suggestion

  # has no tests
  doCheck = false;

```

```
zapzap> Ran 0 tests in 0.000s
zapzap>
zapzap> OK
zapzap> Finished executing setuptoolsCheckPhase
```

We don't need to try to run tests if there are none
