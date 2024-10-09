From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.etc.overlay when combined with environment.etc does not apply users and groups
Date: Wed, 09 Oct 2024 22:03:57 +0000
Message-ID: <345518.c2403509667@nixpkgs.nixlore.dev>
In-Reply-To: <345518@nixpkgs.nixlore.dev>
References: <345518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345518#issuecomment-2403509667
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that composefs doesn't support textual user names and groups at all. It makes sense because the metadata image is assembled statically and doesn't have any knowledge of the UIDs allocated on the system.

So instead, you have to assign UIDs and GIDs.

If this is not possible, you need to dynamically create these files via a systemd service ordered after userborn. You could for example use systemd-tmpfiles to do that.
