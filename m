From: "Gordon-BP" <Gordon-BP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli-extensions.ssh: init at 2.0.5
Date: Thu, 15 Aug 2024 06:15:56 +0000
Message-ID: <334452.c2290741102@nixpkgs.nixlore.dev>
In-Reply-To: <334452@nixpkgs.nixlore.dev>
References: <334452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334452#issuecomment-2290741102
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @katexochen thanks for the review! Looks like I've got some more work to do on the commits - here is what I'm thinking:
1.Roll back all changes
2. Start with a maintainer add, commit with the message "maintainers: add gordon-bp"
3. Add only the `ssh` plugin to `extensions-manual.nix` but do not commit yet
4. Add the python package requirements for the ssh extension to `python-packages.nix`, THEN commit with the message "azure-cli-extensions.ssh: init at 2.0.5"
5. Open the PR and call it "azure-cli-extensions.ssh: init at 2.0.5"

However, since there is no nixpkg for the `oschmod` python package I still need to add it, but it would best be done like this?
1. Start a new branch cloned from `master`
2. Create a new `default.nix` for oschmod in `nixpkgs/pkgs/development/python-modules/oschmod` but don't commit yet.
3. Add oschmod to the list of python modules in `nixpkgs/pkgs/top-level/python-packages.nix` and then commit with the message "python3Packages.oschmod init at 0.3.12"
4. Open a new PR and call it "python3Packages.oschmod: init at 0.3.12"

Please let me know if I'm missing anything in my plan!
