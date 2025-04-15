From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 2.3.0 -> 2.4.0
Date: Tue, 15 Apr 2025 19:26:59 +0000
Message-ID: <398611.c2807261559@nixpkgs.nixlore.dev>
In-Reply-To: <398611@nixpkgs.nixlore.dev>
References: <398611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398611#issuecomment-2807261559
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed in the formatting team meeting today

The CI check for formatting cannot be ignored, it would break the master branch. Other than just formatting it with the formatter, you have these other options:
- Refactor the code, e.g. as @emilazy brought up on Matrix:
  ```nix
  {
    "2.4.0" = range "8.19" "9.0";
  }

  # ...
  
  lib.switch (lib.mapAttrsToList (out: case: { inherit case out; }) …)
  ```

  JSON:
  ```json
  [
    { "case_from": "8.19", "case_to": "9.0", "out": "2.4.0" }
  ]
  ```
  
  List versions individually:
  
  ```nix
  {
    "9.0" = "2.4.0";
    "8.20" = "2.4.0"; # Or 2.2.0? The previous code is misleading
    "8.19" = "2.4.0"; # Same here
    "8.18" = "2.2.0";
    # ...
  }
  ```
  
  We actually suspect that the current code isn't quite right since there's many such overlapping ranges.
- it would be possible to ignore files using treefmt (via [this config](https://github.com/NixOS/nixpkgs/blob/master/ci/default.nix#L32-L50))
  - But then we lose the property of automatic formatting..
  - Complaints about unformatted files would go to package mantainers
  - Could be annoying action-at-a-distance
  - Brings back format bikeshedding, who decides which files should be ignored?
  - Decision: All files have be formatted, we shouldn't start making exceptions
- As an alternative, though a bit tricky, we'd be happy to accept a PR that implements [turning off formatting for a specific range](https://github.com/NixOS/nixfmt/issues/91). see the issue for more discussion
- In theory it's also possible to add special handling for this kind of code, but it doesn't seem worth it
