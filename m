From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Wed, 20 Nov 2024 09:12:20 +0000
Message-ID: <356023.rc1849908105@nixpkgs.nixlore.dev>
In-Reply-To: <356023.rc1849840351@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.rc1849840351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1849908105
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/supportedSystems.nix b/ci/supportedSystems.nix
> @@ -0,0 +1,7 @@
> +[
> +  "aarch64-linux"
> +  "aarch64-darwin"
> +  #"i686-linux"  # !!!

When building graphics drivers, we need to build the corresponding 32 bit package as well. Since eval is not as "costly" anymore, can we restore this?
