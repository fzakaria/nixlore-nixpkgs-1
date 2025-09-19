From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Fri, 19 Sep 2025 10:50:00 +0000
Message-ID: <397284.rc2362517573@nixpkgs.nixlore.dev>
In-Reply-To: <397284.rc2362421698@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev> <397284.rc2362421698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2362517573
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktoppr/0002-Add-support-for-building-with-Swift-Package-Manager.patch b/pkgs/by-name/de/desktoppr/0002-Add-support-for-building-with-Swift-Package-Manager.patch
> @@ -0,0 +1,48 @@
> [...]
> ++            path: "desktoppr",
> ++            exclude: [
> ++                "Info.plist",
> ++                "ToDo.markdown"
> ++            ]
> ++        ),
> ++    ]
> ++)

I agree we should avoid vendoring the patch if it can be fetched instead. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches for best practices.

But I **don't** see why we should block on waiting for upstream to accept the patch; our patch can be dropped when we update to a revision that no longer needs it, just like any other patch 🙂
