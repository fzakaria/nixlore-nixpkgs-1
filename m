From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.wireless.environmentFile doesn't accept complicated paths
Date: Sun, 28 Jan 2024 19:06:44 +0000
Message-ID: <280360.c1913692475@nixpkgs.nixlore.dev>
In-Reply-To: <280360@nixpkgs.nixlore.dev>
References: <280360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280360#issuecomment-1913692475
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason why I thought that the quotation marks in the documentation were incorrect was because environmentFile = "./wireless.env"; gives this error:

That is because the path must be absolute in order for systemd to load it. A relative path would be interpreted relative to the process cwd (so, proably `/`), not to your configuration.

> and the same without the quotation marks works fine.

This works because the `toString` call is resolving the path value it into a string containg the absolute path. To be clear, `./wireless.env` would be converted to something like `"/home/sebastian/my_nixos_config/wireless.env"`.

This is a prefectly legitimate way to do it, in fact it's what I do with my secrets. There are two things to note though:

1. The path may not be accessible to the user/service you are intending to configure. This is not an issue with environment files, because they're handled by systemd and it runs as root, however other users won't be able to traverse your home directory and read it. So, be sure the file is accessible.

2. If the module does not post-process your value with `toString` you will leak the secret by copying it to the store. So, remember to always use `toString` to be sure (calling it two times won't cause any issue).
