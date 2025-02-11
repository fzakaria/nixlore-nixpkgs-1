From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init 1.5.0, make 1.5.0 default
Date: Tue, 11 Feb 2025 12:20:23 +0000
Message-ID: <380968.rc1950750013@nixpkgs.nixlore.dev>
In-Reply-To: <380968.patch.0a0c45fb9884@nixpkgs.nixlore.dev>
References: <380968@nixpkgs.nixlore.dev> <380968.patch.0a0c45fb9884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380968#discussion_r1950750013
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/patches/1_5/recover-account.patch b/pkgs/by-name/ka/kanidm/patches/1_5/recover-account.patch
> @@ -0,0 +1,173 @@
> [...]
> +             }
> +         }
> +-        KanidmdOpt::RecoverAccount { name, commonopts } => {
> ++        KanidmdOpt::RecoverAccount { name, from_environment, commonopts } => {
> +             info!("Running account recovery ...");
> +             let output_mode: ConsoleOutputMode = commonopts.output_mode.to_owned().into();
> ++            let password = if *from_environment {
> ++                match std::env::var("KANIDM_RECOVER_ACCOUNT_PASSWORD") {

Idea: rename this variable to `KANIDM_RECOVER_ACCOUNT_PASSWORD_FILE` and treat it as a file containing the password. Then we won't have secrets in the process environment.
