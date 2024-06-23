From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nextcloud with parameter "dbtableprefix"
Date: Sun, 23 Jun 2024 22:34:27 +0000
Message-ID: <320381.c2185344110@nixpkgs.nixlore.dev>
In-Reply-To: <320381@nixpkgs.nixlore.dev>
References: <320381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320381#issuecomment-2185344110
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the module warning points out that you should add the option manually in `/var/lib/nextcloud/config/config.php`. 
Possibly it could also work that you define it via `services.nextcloud.settings.dbtableprefix = "your_prefix_";` and this will land indirectly in the `override.config.php` over the generated `nextcloud-settings.json`
