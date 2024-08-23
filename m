From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Fri, 23 Aug 2024 21:13:39 +0000
Message-ID: <317858.r2258113233@nixpkgs.nixlore.dev>
In-Reply-To: <317858@nixpkgs.nixlore.dev>
References: <317858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317858#pullrequestreview-2258113233
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Invalid versions, that have a Major version between 10 and 12 and a minor version 2 digits long, currently return the following error instead of the in tended error message:

```error
error: expected a set but found null: null
```

This could be fixed by adding `{ fromMajor = 10; minor = [ ]; }` to the `versionPatterns` list so that it returns the intended error message:

```error
 error: A definition for option `system.stateVersion' is not of type `NixOS release version, e.g. "24.11"'. Definition values:
       - In `/home/jopejoe1/Documents/nixpkgs/nixos/default.nix': "10.11"

```
