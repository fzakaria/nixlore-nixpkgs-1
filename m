From: "sleyfuse" <sleyfuse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: Does not work with lutris
Date: Tue, 19 Mar 2024 22:24:28 +0000
Message-ID: <292620.c2008260080@nixpkgs.nixlore.dev>
In-Reply-To: <292620@nixpkgs.nixlore.dev>
References: <292620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292620#issuecomment-2008260080
X-GitHub-Login: sleyfuse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created an account just to share this. Extremely hacky and unsafe but this allows lutris to work with gamescope with capSysNice enabled.

  myLutrisPkg = let
    hackedPkgs = pkgs.extend (final: prev: {
      buildFHSEnv = args:
        prev.buildFHSEnv (args
          // {
            extraBwrapArgs =
              (args.extraBwrapArgs or [])
              ++ [
                "--cap-add ALL"
              ];
          });
    });
  in
    hackedPkgs.lutris;
    
Basically I overrode the package to add an extra bwrap argument of "--cap-add ALL" which fixes the issues with lutris not being able to get permission to set niceness in the FHS env. Add that to top of file and add myLutrisPkg instead of lutris in your systemPackages. This works with gamemode niceness enabled and gamescope capSysNice.
