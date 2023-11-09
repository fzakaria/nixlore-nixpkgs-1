From: "zilti" <zilti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: 10.0.5 -> 10.0.8
Date: Thu, 09 Nov 2023 16:15:47 +0000
Message-ID: <266491.c1804134177@nixpkgs.nixlore.dev>
In-Reply-To: <266491@nixpkgs.nixlore.dev>
References: <266491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266491#issuecomment-1804134177
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what we should do with this quite hidden script that is not included and, through some magic trickery, makes Pharo start in GUI mode iff it is called `pharo-ui` and located in the same folder as the `pharo` executable:

```bash
#!/usr/bin/env bash
# some magic to find out the real location of this script dealing with symlinks
DIR=$(realpath "$0" )
DIR=$(readlink "$DIR") || DIR="$0";
DIR=$(dirname "$DIR");
cd "$DIR"
DIR=`pwd`
cd - > /dev/null 
# disable parameter expansion to forward all arguments unprocessed to the VM
set -f
# run the VM and pass along all arguments as is
image_name="$1"
shift
"$DIR"/pharo "$image_name" --interactive "$@"
```
