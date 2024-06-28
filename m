From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Fri, 28 Jun 2024 11:09:46 +0000
Message-ID: <315139.rc1658523857@nixpkgs.nixlore.dev>
In-Reply-To: <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1658523857
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +, fetchFromGitHub
> +, copyDesktopItems
> +, makeDesktopItem
> +}:
> +let
> +  version = "0.9.8-beta";
> +in
> +flutter.buildFlutterApplication {

The flutter version should pin to upstream version. See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dart.section.md#flutter-applications-ssec-dart-flutter.

```suggestion
flutter322.buildFlutterApplication {
```

You can find the version in it's workflow run log (of the `0.9.8-beta` commit): https://github.com/jmshrv/finamp/actions/runs/9504242145/job/26196438043#step:5:38
