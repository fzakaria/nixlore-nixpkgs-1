From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamemode scripts are not merged
Date: Fri, 27 Sep 2024 20:44:57 +0000
Message-ID: <343575.c2380026904@nixpkgs.nixlore.dev>
In-Reply-To: <343575@nixpkgs.nixlore.dev>
References: <343575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343575#issuecomment-2380026904
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, this is an interesting case because the module uses an RFC42 `settings` option with `inherit (pkgs.formats.ini { }) type`.

It'd then be the responsibility of the format to specify how attributes should be merged but it doesn't which makes sense as there isn't a generic defined way to merge any conflicting string values in the INI format.

RFC42 doesn't cover this case AFAICT. Perhaps @infinisil could weigh in on this.

I guess the correct course of action would be to explicitly define options for these settings with types that do merging?  
Or perhaps you could do something with `listToValue` here; making it so that a list of lines would be concatenated into a script running each in order?  

@MithicSpirit how would upstream expect you to declare running multiple commands in their INI file?
