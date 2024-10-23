From: "starptr" <starptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.pystray on darwin
Date: Wed, 23 Oct 2024 06:48:16 +0000
Message-ID: <345068.c2431063486@nixpkgs.nixlore.dev>
In-Reply-To: <345068@nixpkgs.nixlore.dev>
References: <345068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345068#issuecomment-2431063486
X-GitHub-Login: starptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to do this yet, but I believe the solution is to set `PYSTRAY_BACKEND` explicitly as described [here](https://pystray.readthedocs.io/en/latest/usage.html#selecting-a-backend). I'm guessing pystray currently selects appindicator as the backend because nix breaks the auto-detection of the platform (this is good for deterministic builds!).
