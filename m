From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd thinks RTC is in local TZ, but it appears not to be
Date: Fri, 13 Dec 2024 13:48:59 +0000
Message-ID: <364925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364925
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
```
~
❯ timedatectl
               Local time: Fri 2024-12-13 10:46:12 -03
           Universal time: Fri 2024-12-13 13:46:12 UTC
                 RTC time: Fri 2024-12-13 13:46:12
                Time zone: America/Argentina/Buenos_Aires (-03, -0300)
System clock synchronized: yes
              NTP service: active
          RTC in local TZ: no

~
❯ date
Fri Dec 13 10:46:13 AM -03 2024
```
Indeed, it is 10:46AM in Argentina.

So, you see that:
* `timedatectl`/`systemd` thinks my RTC (hwclock?) is in UTC
* `timedatectl` displays my local time correctly.
* `date` reports my local time correctly.

HOWEVER, Waybar keeps showing the wrong time, and I dug in a bit today and was quite surprised by this output:
```
~
❯ sudo hwclock --localtime
2024-12-13 13:47:36.543026-03:00

~
❯ sudo hwclock --utc
2024-12-13 10:47:40.175254-03:00
```
This very much is not what I expected, and I feel like might be related to Waybar having an incorrect calculation of my localtime. (**Waybar displays the time as 13:48**).

## extra data
```
~
❯ sudo hwclock --verbose
hwclock from util-linux 2.39.4
System Time: 1734097906.198299
Trying to open: /dev/rtc0
Using the rtc interface to the clock.
Last drift adjustment done at 1733594521 seconds after 1969
Last calibration done at 1733594521 seconds after 1969
Hardware clock is on UTC time
Assuming hardware clock is kept in UTC time.
Waiting for clock tick...
...got clock tick
Time read from Hardware Clock: 2024/12/13 13:51:47
Hw clock time : 2024/12/13 13:51:47 = 1734097907 seconds since 1969
Time since last adjustment is 503386 seconds
Calculated Hardware Clock drift is 0.000000 seconds
2024-12-13 10:51:46.177702-03:00
```
Not sure what to make of this:
* time since last adjustment seems odd, does `timesyncd` not sync to the hwclock?

## Steps To Reproduce

Steps to reproduce the behavior:

1. ...
2. ...
3. ...

## Expected behavior

I would have expected `hwclock --utc` to report the same UTC time as `timedatectl` since `timedatectl` thinks that the RTC clock is in UTC.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364925
