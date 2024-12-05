From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi controller fails to load sdnotify
Date: Thu, 05 Dec 2024 02:37:32 +0000
Message-ID: <361381.c2518961483@nixpkgs.nixlore.dev>
In-Reply-To: <361381@nixpkgs.nixlore.dev>
References: <361381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361381#issuecomment-2518961483
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to patchelf libubnt_sdnotify_jni.so which loads it now, and setting `Type = "notify";` in the service seems to use it.

However setting `Restart = "always";` to the unifi service actually fixes the restoring from backup and is still needed even with sdnotify patched. But I may have missed some other systemd settings.

I've opened https://github.com/NixOS/nixpkgs/pull/361945 for testing
