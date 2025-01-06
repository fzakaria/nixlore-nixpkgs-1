From: "comfysage" <comfysage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: alsa-store.service crashes because `/var/lib/alsa/asound.state` does not exist
Date: Mon, 06 Jan 2025 23:11:34 +0000
Message-ID: <319809.c2574087988@nixpkgs.nixlore.dev>
In-Reply-To: <319809@nixpkgs.nixlore.dev>
References: <319809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319809#issuecomment-2574087988
X-GitHub-Login: comfysage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hacker1024 

> The --ignore flag is documented as "ignore 'No soundcards found' error". This is a different error to a missing `/var/lib/alsa/asound.state` file (which is the case when no store has yet been performed).
> 
> It looks like the proper solution here is to check that that file exists before running the restore command.

the issue was fixed in https://github.com/NixOS/nixpkgs/commit/c8a84a01d57ea72a5e560f69cdd8596b7f7421b2 where it was decided to (instead of checking whether the file exist) ignore the error code when the store file isnt found.
