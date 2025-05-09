From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zammad: upstream backup/restore scripts not included
Date: Fri, 09 May 2025 07:19:39 +0000
Message-ID: <405490.c2865426309@nixpkgs.nixlore.dev>
In-Reply-To: <405490@nixpkgs.nixlore.dev>
References: <405490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405490#issuecomment-2865426309
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scripts exist, but are just not added to the system path. I haven't tested if they work, but you can find them the following way:
```shell
[netali@tyrande:~]$ ls /nix/store/ | grep zammad
4hr4a9w461rfgwm2r6ld2cqm22l9ks6g-wrapped-ruby-zammad-gems-6.3.1
728ac92izvr5zmawvjzdla408z3k1nnk-zammad-6.3.1.drv
ibs5hc7baxj677w7xwhgj3xa070vyrvh-zammad-6.3.1 <----------
kn5b8zv0k5330ihadh935nvg01w16xyh-wrapped-ruby-zammad-gems-6.3.1.drv
wgg39wy9j4l3il7hgln2cqsgggvry5vw-zammad-gems-6.3.1
wvk6z6zz7dsswdgwdgqyc2wiy2dj97fz-zammad-gems-6.3.1.drv

[netali@tyrande:~]$ ls /nix/store/ibs5hc7baxj677w7xwhgj3xa070vyrvh-zammad-6.3.1/contrib/backup/
config.dist  functions  zammad_backup.sh  zammad_db_user_helper.sh  zammad_restore.sh
```
If you could test if they work, I would then open a pull request to add them to the system path.
