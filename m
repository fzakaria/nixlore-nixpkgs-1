From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Sun, 29 Mar 2026 22:40:01 +0000
Message-ID: <333546.rc3006874675@nixpkgs.nixlore.dev>
In-Reply-To: <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev> <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#discussion_r3006874675
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -1,29 +1,372 @@
> [...]
> +      Description = "Simple macOS system monitor in your menu bar";
> +      LSApplicationCategoryType = "public.app-category.utilities";
> +      LSMinimumSystemVersion = "11.0";
> +      LSUIElement = true;
> +      NSAppTransportSecurity = {
> +        NSAllowsArbitraryLoads = true;
> +      };
> +      NSBluetoothAlwaysUsageDescription = "This permission allows obtaining battery level of Bluetooth devices";

This plist somehow doesn't get installed correctly. I fail with:

> This app has crashed because it attempted to access privacy-sensitive data without a usage description. The app's Info.plist must contain an NSBluetoothAlwaysUsageDescription key with a string value explaining to the user how the app uses this data.

Which is weird, because I have it present in `result/Applications/Stats.app/Contents/Info.plist`... but something's not right.
