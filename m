From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: init at v0.3.0
Date: Sat, 19 Apr 2025 23:19:58 +0000
Message-ID: <399316.c2816902198@nixpkgs.nixlore.dev>
In-Reply-To: <399316@nixpkgs.nixlore.dev>
References: <399316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399316#issuecomment-2816902198
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ## `Log`
> > ```
> >        last 25 log lines:
> >        > Running phase: fixupPhase
> >        > shrinking RPATHs of ELF executables and libraries in /nix/store/4x97j3rqilmzilzalb0aa2s2z7wn3x7q-wrkflw-0-unstable-2025-04-14
> >        > shrinking /nix/store/4x97j3rqilmzilzalb0aa2s2z7wn3x7q-wrkflw-0-unstable-2025-04-14/bin/wrkflw
> >        > checking for references to /build/ in /nix/store/4x97j3rqilmzilzalb0aa2s2z7wn3x7q-wrkflw-0-unstable-2025-04-14...
> >        > patching script interpreter paths in /nix/store/4x97j3rqilmzilzalb0aa2s2z7wn3x7q-wrkflw-0-unstable-2025-04-14
> >        > stripping (with command strip and flags -S -p) in  /nix/store/4x97j3rqilmzilzalb0aa2s2z7wn3x7q-wrkflw-0-unstable-2025-04-14/bin
> >        > Running phase: installCheckPhase
> >        > Executing versionCheckPhase
> >        > Did not find version 0-unstable-2025-04-14 in the output of the command /nix/store/4x97j3rqilmzilzalb0aa2s2z7wn3x7q-wrkflw-0-unstable-2025-04-14/bin/wrkflw --help
> >        > GitHub Workflow validator and executor
> >        >
> >        > Usage: wrkflw [OPTIONS] [COMMAND]
> >        >
> >        > Commands:
> >        >   validate  Validate GitHub workflow files
> >        >   run       Execute GitHub workflow files locally
> >        >   tui       Open TUI interface to manage workflows
> >        >   help      Print this message or the help of the given subcommand(s)
> >        >
> >        > Options:
> >        >   -v, --verbose  Run in verbose mode with detailed output
> >        >   -h, --help     Print help
> >        >   -V, --version  Print version
> >        > Did not find version 0-unstable-2025-04-14 in the output of the command /nix/store/4x97j3rqilmzilzalb0aa2s2z7wn3x7q-wrkflw-0-unstable-2025-04-14/bin/wrkflw --version
> >        > wrkflw 0.2.1
> >        For full logs, run:
> >          nix log /nix/store/i8rx7aq6dhq39g4jyg3lrxi10mkc5m39-wrkflw-0-unstable-2025-04-14.drv
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > ## `nixpkgs-review` result
> > Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> > ## Command: `nixpkgs-review pr 399316`
> > ### `x86_64-linux`
> > ❌ 1 package failed to build:
> > For some reason the version outlined is 0.2.1, although in the upstream repo I do not see any tag nor release with that version edit: The version is defined in the Cargo.toml file: https://github.com/bahdotsh/wrkflw/blob/fb65b6765439f1048d37f935d8527d419377a621/Cargo.toml#L3
> 
> The build work fine, the issue can be related with the changes that @awwpotato request...
Might be related to it, although it is a bit unconventional I'd advice updating the version to 0.2.1 instead of having the 0-unstable-2025-04-14, although I understand that would be a bit painful in the future to keep track of specially if the upstream maintainers never change the version and we keep using the 0-unstable naming for the versioning.

> 
> ![image](https://private-user-images.githubusercontent.com/10554636/435428321-0787b48d-11f3-42c6-8940-155b6c205438.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDUxMDQ3OTEsIm5iZiI6MTc0NTEwNDQ5MSwicGF0aCI6Ii8xMDU1NDYzNi80MzU0MjgzMjEtMDc4N2I0OGQtMTFmMy00MmM2LTg5NDAtMTU1YjZjMjA1NDM4LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA0MTklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNDE5VDIzMTQ1MVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTkxYjExZWE3MzI0M2FkMDdiZjZkM2FmMTg1NTQxODg5ODliMjA0MTFiODVlMzY1NjUzYTFjZmNiZTE3NmNjNTAmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.RmoPybCqYrnIY_xOAUwHwvbnuE4ho6NdYG2E-A9LqVA) ![image](https://private-user-images.githubusercontent.com/10554636/435428439-0cd17bd1-f164-4a5a-905a-e5a46ca182e5.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NDUxMDQ3OTEsIm5iZiI6MTc0NTEwNDQ5MSwicGF0aCI6Ii8xMDU1NDYzNi80MzU0Mjg0MzktMGNkMTdiZDEtZjE2NC00YTVhLTkwNWEtZTVhNDZjYTE4MmU1LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA0MTklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNDE5VDIzMTQ1MVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWUzNjQxMWU3M2EwNjYwN2IxYjI0ZWVlZWQzMWNlZDRiYTc2NGUzMjQxMmMwOTlkOWMzYTdmOTQxNjhlMWQ4NjYmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.Y6V9ASTdDYXfqe_1wVMKvQvmyyyYtMxZdjdYjd-dv8g)
