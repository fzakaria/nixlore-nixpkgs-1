From: "Makrennel" <Makrennel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `environment.variables` to `environment.shellVariables`
Date: Sat, 08 Jun 2024 19:48:47 +0000
Message-ID: <265890.c2156154222@nixpkgs.nixlore.dev>
In-Reply-To: <265890@nixpkgs.nixlore.dev>
References: <265890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265890#issuecomment-2156154222
X-GitHub-Login: Makrennel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
> ```
>     # sudo[13522]: pam_env(sudo:session): Expandable variables must be wrapped in {} <@srv1.local:whitetip.borg> - ignoring
> ```
>
> I'm happy to migrate to `environment.sessionVariables` if shown how.

@bjornfor Now that I look at it, I think this partially goes towards what I'm saying with regard to the NixOS option obfuscating the pam_env syntax: pam_env has some of its own variables starting with `@` and it will try to expand them if they are wrapped with curly braces. This shouldn't actually stop pam from declaring the variable as you specified because it isn't followed by curly braces, it'll just pollute your journal with warnings. I'm pretty sure if you want to stop the warnings you can just escape the `@` with a backslash.

But I think this goes towards what I'm saying in that I think the syntax obfuscation along with running twice from both pam and `/etc/profile` is confusing and problematic. I would probably agree with @kira-bruneau that generally it is better to declare variables in `environment.sessionVariables` so that pam can manage them universally without hooking into the shell scripts, but I think it'd be best to also stop obfuscating the syntax as it is, and not duplicate the declaration into `/etc/profile`. That said, I'm in favour of moving the current `environment.variables` to `environment.shellVariables` – the distinction between `sessionVariables` and `variables` isn't very clear as it is right now.
