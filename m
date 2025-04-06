From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] airwin2rack: init at 2.13.0
Date: Sun, 06 Apr 2025 12:44:32 +0000
Message-ID: <371759.c2781405542@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759#issuecomment-2781405542
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently, the release's tag didn't quite match the commit previously used? Fixed the hash as needed.

It presumably didn't match, and doesn't match again now, because the tag is an ever-updating one like the `Nightly` one:

![image](https://github.com/user-attachments/assets/f5c499ba-b369-4c34-b452-6e644bebd1ee)

Please revise the packaging of this. As-is, checking `src` will produce a hash mismatch whenever upstream re-tags a new commit under the `DAWPlugin` tag, making the package unreliable.

This should be (for the commit that the tag is currently pointing at):
```nix
{
  version = "2.12.0-unstable-2025-04-06";
  src = fetchFromGitHub {
    owner = "baconpaul";
    repo = "airwin2rack";
    rev = "595eb7c7ccec5f9e662f8d620579a91dab60c1ff";
    fetchSubmodules = true;
    hash = "sha256-gBphJ6WSPw6DOQk64w8GmLrtuYSF7NFEf6xK1oxOF3w=";
  };
}
```

For auto-updating support, `unstableGitUpdater` has options to only recognise tags in a certain format for the version base, but for now, just getting the `src` to be reliable should be the main priority.
