From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: update apps, move notify_push app into `nextcloud-notify_push` package
Date: Wed, 05 Feb 2025 10:39:21 +0000
Message-ID: <379558.rc1942634298@nixpkgs.nixlore.dev>
In-Reply-To: <379558.patch.b8eb9480dc30@nixpkgs.nixlore.dev>
References: <379558@nixpkgs.nixlore.dev> <379558.patch.b8eb9480dc30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379558#discussion_r1942634298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/notify_push.nix b/pkgs/servers/nextcloud/notify_push.nix
> @@ -20,6 +24,21 @@ rustPlatform.buildRustPackage rec {
> [...]
>    passthru = rec {
> +    app = fetchNextcloudApp {
> +      appName = "notify_push";
> +      appVersion = version;
> +      hash = "sha256-4yCs4Q25PhYVICAIFlNiRTOFvL0JdmUwR5bNxp54GiA=";
> +      license = "agpl3Plus";
> +      # no homepage set, but check-meta fails if it's null.
> +      homepage = "";

```suggestion
      homepage = "https://github.com/nextcloud/notify_push";
```
