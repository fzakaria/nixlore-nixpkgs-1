From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Tue, 27 Feb 2024 19:15:37 +0000
Message-ID: <262427.c1967427291@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-1967427291
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is an awesome start - thanks for doing all of this!
> 
> I'm trying to use your code on my server in order to setup homebridge and control a Nest thermostat but the problem I'm facing is when I try to download the Homebridge Nest plugin it fails to install.
> 
> I'd be eternally grateful if you could take a look in to this :)

I've found that some plugins fail to install as well, and unfortunately I haven't figured out what the solution is.  I can't figure out if its a permissions issue, or if the homebridge process doesn't have access to some packages that it needs.

I had trouble installing the Homebridge Unifi Protect plugin, because it depends on ffmpeg-for-homebridge node package, which has a custom install script which fails: https://github.com/homebridge/ffmpeg-for-homebridge/blob/latest/install.js

Similarly, the Homebridge Nest plugin seems to depend on the protobufjs node package, which has a custom postinstall script: https://github.com/protobufjs/protobuf.js/blob/master/scripts/postinstall.js

Not sure yet what they have in common, other than both erroring to spawn a process and/or missing a file.

My workaround for the time being, until I or someone else is able to figure it out, was to manually install the package as root, and then change all the permissions back to `homebridge` user and group 

Something like (Note, i didn't test these, but gives the general idea):
```
# change to root
sudo su
# homebridge config dir
cd /var/lib/homebridge
# Install the package manually
npm install --save homebridge-nest@4.6.9
# Make sure owner and group on all files is homebridge
chown -R homebridge .
chgrp -R homebridge .
```
Then, back in the homebridge UI, re-attempt to install the homebridge nest plugin.  It should see the files already exist, and then add the plugin to the UI.

If you end up figuring out what's causing the ENOENT, please let me know!
