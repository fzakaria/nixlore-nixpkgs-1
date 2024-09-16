From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 16 Sep 2024 20:13:39 +0000
Message-ID: <336824.rc1761839436@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1761208018@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1761208018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1761839436
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix

I don't really mind `avalonia_11`.  It's probably optimistic to think we can upgrade even minor versions, given the way dependencies work in nuget.

Even just doing `11.0.10` -> `11.0.11` broke `nugetmods-app`, requiring this hack:

https://github.com/NixOS/nixpkgs/blob/b768ee8f6e592a4e8a680068e27506bae9d69b22/pkgs/by-name/ne/nexusmods-app/package.nix#L47
