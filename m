From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweethome3d: fix list of platforms and darwin build
Date: Tue, 21 Jan 2025 20:30:47 +0000
Message-ID: <359837.c2605677890@nixpkgs.nixlore.dev>
In-Reply-To: <359837@nixpkgs.nixlore.dev>
References: <359837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359837#issuecomment-2605677890
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the files in `lib/macosx` do not support aarch64 indeed. But I added a `rm -rf lib/macosx` in the post patch and the app built and ran just fine so I guess it is safe to assume they're not needed.

![image](https://github.com/user-attachments/assets/abc475dc-dc46-4c52-9bde-6115b34ab729)

The binary they ship on their website does support aarch64:
https://github.com/user-attachments/assets/489e8959-f0dc-4e4a-9d36-28b35a5dee27

But it also ships libgluegen and libjogl with aarch64 support in `Contents/app`

https://github.com/user-attachments/assets/aa4e8e04-f6e5-480e-a77d-dadd4fe5d0ae

The upstream version definitely loads the libraries in runtime:
https://github.com/user-attachments/assets/6656d6bf-ee62-4e96-bf65-00ae2d0fce7e

EDIT: to produce the binary similar to upstream we actually need to use `ant macosxBundle`. Will open a PR tomorrow.
