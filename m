From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vmagent: 24.11 vmagent is json when it needs to be yaml
Date: Tue, 01 Apr 2025 16:44:04 +0000
Message-ID: <394736.c2769964685@nixpkgs.nixlore.dev>
In-Reply-To: <394736@nixpkgs.nixlore.dev>
References: <394736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394736#issuecomment-2769964685
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It confuses me: can you double check your own  that you pass down via `scrape_config_files`?

In the error it says that it can not unmarshal from the given srape_config_file `cannot unmarshal data from 'scrape_config_files' /run/credentials/vmagent.service/homeassistan...` (and then you cutted the rest of the error text).

Thus i have the feeling that the error is in one of your manually provided yaml files.

About the json claim.

As dotlambda already wrote, YAML 1.1 is a superset of JSON, thus all valid jsons should also be a valid yaml. 

The `pkgs.format.yaml` also calls internally just `builtins.toJSON` (and then a formatter for yml files).
The  change in unstable was just made because its more clear for the module maintainers then (and other developers), that vmagent actually reads a yaml file.
