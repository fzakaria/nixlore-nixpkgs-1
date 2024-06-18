From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 16.11.5 -> 17.1.1
Date: Tue, 18 Jun 2024 09:49:45 +0000
Message-ID: <313984.c2175681944@nixpkgs.nixlore.dev>
In-Reply-To: <313984@nixpkgs.nixlore.dev>
References: <313984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313984#issuecomment-2175681944
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apart from changing the environment variable and possibly telling people to change [the setting](https://docs.gitlab.com/17.0/ee/administration/settings/continuous_integration.html#enable-runner-registrations-tokens) (until 18.0), what else is needed to get this in a mergeable state?

There are some options such as `--max-timeout` and `--tag-list` which the new `gitlab-runner register` (from 17.0 I think) will entirely refuse if `CI_SERVER_TOKEN` (this is the runner authentication token) is used instead of the legacy `REGISTRATION_TOKEN`. Afaik `maxTimeout` is always either 0 or some other value, so we would at least need to allow null and then not use the option, assuming the new runner registration workflow is used.
```
Jun 17 12:51:01 <redacted> gitlab-runner-configure[1054640]: FATAL: Runner configuration other than name and executor configuration is reserved (specifically --locked, --access-level, --run-untagged, --maximum-timeout, --paused, --tag-list, and --maintenance-note) and cannot be specified when registering with a runner authentication token. This configuration is specified on the GitLab server. Please try again without specifying any of those arguments. For more information, see https://docs.gitlab.com/ee/ci/runners/new_creation_workflow.html#changes-to-the-gitlab-runner-register-command-syntax
```
