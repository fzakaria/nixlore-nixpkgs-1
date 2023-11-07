From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `environment.variables` to `environment.shellVariables`
Date: Tue, 07 Nov 2023 10:11:12 +0000
Message-ID: <265890.c1798201094@nixpkgs.nixlore.dev>
In-Reply-To: <265890@nixpkgs.nixlore.dev>
References: <265890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265890#issuecomment-1798201094
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A data point from my nixos-config.git repo, which explicitly relies on environment.variables:
```nix
    # Not using environment.sessionVariables due to PAM not liking
    # values like BORG_REPO = "backup@server.example". When running
    # sudo with such a config this shows up in the journal:
    #
    # sudo[13522]: pam_env(sudo:session): Expandable variables must be wrapped in {} <@srv1.local:whitetip.borg> - ignoring
    environment.variables = mkIf (cfg.jobs ? "default") {
      BORG_REPO = "${cfg.jobs."default".repository}";
    };
```
I'm happy to migrate to `environment.sessionVariables` if shown how.
