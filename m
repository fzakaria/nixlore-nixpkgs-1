From: "breakingflower" <breakingflower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid service not working out of the box
Date: Tue, 21 Jan 2025 20:18:42 +0000
Message-ID: <370689.c2605656672@nixpkgs.nixlore.dev>
In-Reply-To: <370689@nixpkgs.nixlore.dev>
References: <370689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370689#issuecomment-2605656672
X-GitHub-Login: breakingflower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, the temp user e.g. `syncoid` might have created known_hosts that existed with a different name. 

A workaround could be to remove the offending host from the known_hosts file, but this did not seem to work. Instead, I've disabled host key checking as follows: 
A workaround is to use 
```
        extraArgs = [
          "--sshoption=StrictHostKeyChecking=off"
        ];
``` 
although use it at your own peril
