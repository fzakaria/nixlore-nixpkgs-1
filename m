From: "btlogy" <btlogy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jitsi Breakout rooms missing
Date: Thu, 12 Feb 2026 09:52:52 +0000
Message-ID: <330169.c3889853397@nixpkgs.nixlore.dev>
In-Reply-To: <330169@nixpkgs.nixlore.dev>
References: <330169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330169#issuecomment-3889853397
X-GitHub-Login: btlogy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `jicofo-start[<pid>]: INFO: No breakout room component discovered.`

Maybe more relevant with some context around:
```
$ journalctl --no-pager -u jicofo -g component
jicofo-start[<pid>]: INFO: No breakout room component discovered.
jicofo-start[<pid>]: INFO: Will discover components for meet.example.com
jicofo-start[<pid>]: WARNING: Discovered components: [Component(type=conference_duration, address=conferenceduration.meet.example.com), Component(type=av_moderation, address=avmoderation.meet.example.com), Component(type=speakerstats, address=speakerstats.meet.example.com), Component(type=end_conference, address=endconference.meet.example.com), Component(type=room_metadata, address=metadata.meet.example.com)]
jicofo-start[<pid>]: INFO: Using av_moderation component at avmoderation.meet.example.com.
jicofo-start[<pid>]: INFO: No breakout room component discovered.
jicofo-start[<pid>]: INFO: VisitorsComponentManager is now disabled with address null
jicofo-start[<pid>]: INFO: Using room_metadata component at metadata.meet.example.com.
```
I'm not sure if/how the breakout room component should be discovered.
But I see it listed in the lua config. of prosody:
```
disco_items = {
{ "lobby.meet.example.com", "lobby.meet.example.com MUC endpoint"};
{ "internal.auth.meet.example.com", "internal.auth.meet.example.com MUC endpoint"};
{ "breakout.meet.example.com", "breakout.meet.example.com MUC endpoint"};
{ "conference.meet.example.com", "conference.meet.example.com MUC endpoint"};
{ "lobby.meet.example.com", "lobby.meet.example.com MUC endpoint"};
{ "internal.auth.meet.example.com", "internal.auth.meet.example.com MUC endpoint"};
{ "breakout.meet.example.com", "breakout.meet.example.com MUC endpoint"};
{ "conference.meet.example.com", "conference.meet.example.com MUC endpoint"};
};
```
> ah for me this was fixed in: deb236c

I'll double check, but deb236c834d1d1d8da763054e7e7bc9bacf495a8 which has been merged in [25.11](https://github.com/NixOS/nixpkgs/releases/tag/25.11) back in Nov does not seem to have fixed this for me in 25.11.20260207.23d72da!
