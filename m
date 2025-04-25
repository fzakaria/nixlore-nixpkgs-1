From: "I-Want-ToBelieve" <I-Want-ToBelieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcbuild.xcrun: issues in fallback handling
Date: Fri, 25 Apr 2025 03:16:11 +0000
Message-ID: <376958.c2829282319@nixpkgs.nixlore.dev>
In-Reply-To: <376958@nixpkgs.nixlore.dev>
References: <376958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376958#issuecomment-2829282319
X-GitHub-Login: I-Want-ToBelieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xcrun provided by nixpkgs breaks the package verification of the electron program
```fish
xsdc-translator on  dev [$] via  v20.18.1 via ❄️  impure (devenv-shell-env) 
❯ which xcrun
/nix/store/l2j4vv991n0kl6w1926r1a7ydbk1s986-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin/xcrun

xsdc-translator on  dev [$] via  v20.18.1 via ❄️  impure (devenv-shell-env) 
❯ xcrun notarytool
warning: unhandled Platform key FamilyPlatforms
warning: unhandled Platform key FamilyDisplayName
warning: unhandled Platform key FamilyDisplayName
warning: unhandled Platform key FamilyPlatforms
warning: unhandled Platform key FamilyDisplayName
warning: unhandled Platform key FamilyPlatforms
warning: unhandled Platform key FamilyDisplayName
warning: unhandled Platform key FamilyPlatforms
warning: unhandled Platform key FamilyDisplayName
warning: unhandled Platform key FamilyPlatforms
warning: unhandled Platform key FamilyDisplayName
warning: unhandled Platform key FamilyDisplayName
warning: unhandled Platform key FamilyPlatforms
warning: unhandled Platform key FamilyDisplayName
warning: unhandled Platform key FamilyPlatforms
warning: unhandled Platform key FamilyDisplayName
warning: unhandled Platform key FamilyPlatforms
warning: unhandled Platform key FamilyDisplayName
OVERVIEW: Manage submissions to the Apple notary service

USAGE: notarytool <subcommand>

OPTIONS:
  --version               Show the version.
  -h, --help              Show help information.

SUBCOMMANDS:
  store-credentials       Save Notary service credentials to the Keychain. Leave credential options not specified for interactive prompts.
  submit                  Submit an archive to the Notary service
  info                    Get status information for a submission
  wait                    Wait for completion of a previous submission
  history                 Get a list of previous submissions for your team
  log                     Retrieve notarization log for a single completed submission

  See 'notarytool help <subcommand>' for detailed help.
```
The following is the correct situation, no warning
```
❯ which xcrun
/usr/bin/xcrun

~ 
❯ xcrun notarytool
OVERVIEW: Manage submissions to the Apple notary service

USAGE: notarytool <subcommand>

OPTIONS:
  --version               Show the version.
  -h, --help              Show help information.

SUBCOMMANDS:
  store-credentials       Save Notary service credentials to the Keychain. Leave credential options not specified for interactive prompts.
  submit                  Submit an archive to the Notary service
  info                    Get status information for a submission
  wait                    Wait for completion of a previous submission
  history                 Get a list of previous submissions for your team
  log                     Retrieve notarization log for a single completed submission

  See 'notarytool help <subcommand>' for detailed help.

~ 
```
