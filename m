From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombi: init at 0.4.9
Date: Mon, 23 Jun 2025 02:54:39 +0000
Message-ID: <418057.c2994748538@nixpkgs.nixlore.dev>
In-Reply-To: <418057@nixpkgs.nixlore.dev>
References: <418057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418057#issuecomment-2994748538
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa I looked into it and I don't think there is an easy way to fix this.

- Looks like there is a separate xtask project using which Cargo.toml and other files are patched: https://github.com/tombi-toml/tombi/blob/aefa853123ce5e84b8a000c067737f8d0bad57ab/xtask/src/command/set_version.rs#L34
- And then based on cargo file version, the version is picked from the clap's macro: https://github.com/tombi-toml/tombi/blob/aefa853123ce5e84b8a000c067737f8d0bad57ab/rust/tombi-cli/src/app.rs#L18
- And looks like they are running set-version github workflow and patching things in their CI action: https://github.com/tombi-toml/tombi/blob/aefa853123ce5e84b8a000c067737f8d0bad57ab/.github/workflows/release_cli_vscode.yml#L96

This seems a bit more complicated to fix the version. Any recommendations ?
