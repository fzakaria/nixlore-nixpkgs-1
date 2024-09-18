From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Come up with a more appropriate flag name for the confusing `--use-remote-sudo`
Date: Wed, 18 Sep 2024 15:15:25 +0000
Message-ID: <342657.c2358755569@nixpkgs.nixlore.dev>
In-Reply-To: <342657@nixpkgs.nixlore.dev>
References: <342657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342657#issuecomment-2358755569
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. I'm not familiar with polkit/systemd authentication stuff (I didn't reach that level of nerdness).

You don't have to. When you run `systemd start foo.service` and forget to prefix with `sudo`, that password prompt showing up in terminal window or the dialog (if you are using a desktop manager like gnome or kde) is what I'm talking about. We can also access root privilege by leveraging systemd services (and we are somehow already doing that?), and the effect would be the same.

> 3\. At what point exactly will the password prompt appear in the case of (1)?

It should use systemd+polkit authentication in all cases, so when the user isn't root the prompt will just appear,.and when it is, everything works as before. We would do the same trick for remote deployment, as we are doing for remote sudo now.

> 2\. It looks like you didn't mention the "what would be the new name" part. I agree with "a generic `--authenticate-when-needed`".

As noted, no more flags are needed.

> For the (3), what does "authenticate with sudo" mean?

Sudo has a fine-grained control over what command a user can run, and people may still want to make use of that (like creating a user with sudo privilege limited to several commands for maintenance purpose). So we should probably keep `--use-remote-sudo` as it is, but we don't need to recommend it to users.
