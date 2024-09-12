From: "waldman" <waldman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsswitch.nix breaks internal DNS resolution for OpenVPN3
Date: Thu, 12 Sep 2024 00:41:00 +0000
Message-ID: <339836.c2345033505@nixpkgs.nixlore.dev>
In-Reply-To: <339836@nixpkgs.nixlore.dev>
References: <339836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339836#issuecomment-2345033505
X-GitHub-Login: waldman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, got a better work-around than remount rw, find the file on `/nix/store`, edit it, remount read-only and then rinse and repeat on every `nix-switch rebuild`.

For any one out-there that could find this useful... Just:
```
$ sudo -i
# rm /etc/nsswitch.conf
# cat /etc/static/nsswitch.conf > /etc/nswitch.conf
```

Now, open `/etc/nswitch.conf` and edit it as you please, then:
```
# chattr +i /etc/nsswitch.conf
```
The command above will make the file immutable so new `nix-switch rebuild` will not overwrite it! =))
