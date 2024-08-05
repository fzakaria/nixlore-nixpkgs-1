From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud unhandled exception is thrown by nextcloud-setup.service relating to missing locales.
Date: Mon, 05 Aug 2024 11:50:05 +0000
Message-ID: <332025.c2268885671@nixpkgs.nixlore.dev>
In-Reply-To: <332025@nixpkgs.nixlore.dev>
References: <332025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332025#issuecomment-2268885671
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is supportedLocales: Nextcloud tries to do setlocale against different locales in its install process: https://github.com/nextcloud/server/blob/8511b89579b761798ea4f6ecf9257cad8d0bc462/lib/private/legacy/OC_Util.php#L931

I'm not sure why it's doing that in your case, but I'd suggest to not set `supportedLocales` and try again.
