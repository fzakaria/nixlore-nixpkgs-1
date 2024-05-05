From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation-script: do less when usrbinenv is null
Date: Sun, 05 May 2024 19:35:35 +0000
Message-ID: <309336.c2094923714@nixpkgs.nixlore.dev>
In-Reply-To: <309336@nixpkgs.nixlore.dev>
References: <309336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309336#issuecomment-2094923714
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue then becomes that when switching from not-null to null, you get a dangling symlink. I'm against this approach.

I thought about this as well, though the existing module does not handle the case when a user always had `environment.usrbinenv = null` prior to deployment, and so it tries to remove a path that it never had responsibility over in the first place.
