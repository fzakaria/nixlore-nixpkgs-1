From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgmatic: allow running under different users
Date: Tue, 19 Dec 2023 03:48:38 +0000
Message-ID: <275323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275323
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I have a small Nextcloud instance which gets backed up regularly (database and files) by a custom script using borgbackup which runs under the same user as the Nextcloud to not break Postgres socket authentication and increase security by not running as root.

I was looking into replacing my custom backup script with borgmatic and noticed that there seems to be no options to allow running specific configurations as a different user.

I thought that implementing options similar to [`services.borgbackup.jobs`](https://search.nixos.org/options?channel=23.11&show=services.borgbackup.jobs&from=0&size=50&sort=relevance&type=packages&query=services.borgbackup.jobs) would be possible by generating separate configuration directories for each job and using the `--config` command line option of borgmatic.

If there is interest in this feature by @imlonghao I would be willing to work on a implementation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275323
