From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Fri, 01 Dec 2023 13:25:01 +0000
Message-ID: <271442.c1836115394@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-1836115394
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That option only switches the squeezelite package the services uses, but does not do any other setup of pulseaudio for you. pulseaudio is still a user-specific sound server so the user squeezelite runs as will also need to be running a pulseaudio daemon, which is started on user log in. Even if the dynamic user could write to their home directory, I still suspect it wouldn't work as desired.

Can you provide a bit more information on your exact use case? Are you trying to use this headless? Why is the default alsa package not sufficient?
