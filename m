From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical install fails: error: attribute 'fileSystems."/boot".options' already defined
Date: Sun, 02 Feb 2025 15:53:29 +0000
Message-ID: <378836.c2629449810@nixpkgs.nixlore.dev>
In-Reply-To: <378836@nixpkgs.nixlore.dev>
References: <378836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378836#issuecomment-2629449810
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that you added the Windows EFI partition to be mounted at `/boot` along side your  linux a EFI at  `/dev/sdc1` (according your linked logs).

That results in having two definitions for `/boot` in the config.
You might want to not add the windows boot at all, if you dont want to install any linux stuff on it.

I dont know what the calamares installer does, but if its auto selecting, you might not want to use it, but install the system manually.
