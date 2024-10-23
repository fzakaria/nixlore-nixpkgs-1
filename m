From: "aymanbagabas" <aymanbagabas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: add user, group, and dataDir options
Date: Wed, 23 Oct 2024 15:40:43 +0000
Message-ID: <350715.c2432672549@nixpkgs.nixlore.dev>
In-Reply-To: <350715@nixpkgs.nixlore.dev>
References: <350715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350715#issuecomment-2432672549
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see. The `systemd.services.<service>.serviceConfig.StateDirectory` can be set to your `dataDir`to allow configuring where to store data. See https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html

Correct, but the state directory will _always_ live under `/var/lib` which doesn't work for me. I want to be able to store the data directory on a separate storage, and I can't do so using `StateDirectory`.

> Running a service as your user account is not a good practice and should not be promoted, however, you can still override the service to achieve that.

I understand that. In my case, I'm running a NixOS VM with a bunch of services storing their data in a separate storage and want to have consistent permissions across the services and files. Most service modules here allow overriding the user/group options.
