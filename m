From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: pin jdk version to jdk17
Date: Fri, 22 Mar 2024 17:24:43 +0000
Message-ID: <297556.c2015560242@nixpkgs.nixlore.dev>
In-Reply-To: <297556@nixpkgs.nixlore.dev>
References: <297556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297556#issuecomment-2015560242
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we just made the script use the environment, BUT we added `--suffix PATH : ${jdk17}/bin` to the script with `wrapProgram`/`makeWrapper`.
This way if the user has no java installed, it will still work (like it did previously), however if the user has another `jdk` installed, because we used `--suffix`, the user's java version will get used. I've seen something similar done with a dotnet LSP too.

(However this might mean a bit of lost storag due to 2 java versions installed at the same time)

Though this is also a solution, I still mostly think that the *nix mindset* can be put aside for LS packages
