From: "Alanazane" <Alanazane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apotris: init at 4.1.0
Date: Sun, 07 Sep 2025 00:25:32 +0000
Message-ID: <344427.c3263309193@nixpkgs.nixlore.dev>
In-Reply-To: <344427@nixpkgs.nixlore.dev>
References: <344427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344427#issuecomment-3263309193
X-GitHub-Login: Alanazane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to fix things as well in the meantime, I ended up wrapping the program to have it run from the root of the package (I have no idea if this is the correct fix to do on the nix side lol):
`  postInstall = ''
    wrapProgram $out/bin/Apotris --run "cd $out"
  '';
`
Since from what I can tell Apotris expects the binary to be in the root of the package, it didn't find the assets folder as is.  This fixed the error message and the sounds/music.

I also updated to the latest git version, and that fixed at least the game save (I think when I glanced at the code the replay saving is separate) :tada: 

Thanks for taking a look at the issues :)
