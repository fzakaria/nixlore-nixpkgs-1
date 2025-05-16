From: "linnnus" <linnnus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd dependency cycles should be able to cause a build failure
Date: Fri, 16 May 2025 12:47:52 +0000
Message-ID: <360426.c2886627856@nixpkgs.nixlore.dev>
In-Reply-To: <360426@nixpkgs.nixlore.dev>
References: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426#issuecomment-2886627856
X-GitHub-Login: linnnus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked a bit at this (as a complete outsider to the systemd project), and adding more structured output may be a bit tricky because of the way`systemd-analyze` works:

[The verify verb][verb_verify-definition] works by [installing a loghandler][install-log-cb], then [creating a `Manager` instance][create-manager] and [loading all the units from the command line into that `Manager`][load-units]. All logs generated during the loading of units is passed to the loghandler. [The loghandler][log-cb] blindly collects all log messages with a severity greater than `LOG_WARN` into a set `s`. The result of the command [is determined wholly by whether `s` is empty][s-check] after all the units have been loaded.

So while the command *does* implement [a few custom checks][customchecks], most of the heavy lifting – including, crucially, cycle detection – is done somewhere else, deeper within the system and `systemd-analyze verify` simply inspects the logging output. Thus, it seems to me that adding structured output would likely require a lot of work. 

[verb_verify-definition]: https://github.com/systemd/systemd/blob/b2ef1818e68c455e08fb74421e37f325cea5a419/src/analyze/analyze-verify.c#L57
[create-manager]: https://github.com/systemd/systemd/blob/b2ef1818e68c455e08fb74421e37f325cea5a419/src/analyze/analyze-verify-util.c#L305-L315
[install-log-cb]: https://github.com/systemd/systemd/blob/b2ef1818e68c455e08fb74421e37f325cea5a419/src/analyze/analyze-verify-util.c#L295-L298
[log-cb]: https://github.com/systemd/systemd/blob/b2ef1818e68c455e08fb74421e37f325cea5a419/src/analyze/analyze-verify-util.c#L20
[load-units]: https://github.com/systemd/systemd/blob/b2ef1818e68c455e08fb74421e37f325cea5a419/src/analyze/analyze-verify-util.c#L317-L341
[s-check]: https://github.com/systemd/systemd/blob/b2ef1818e68c455e08fb74421e37f325cea5a419/src/analyze/analyze-verify-util.c#L346-L364
[customchecks]: https://github.com/systemd/systemd/blob/b2ef1818e68c455e08fb74421e37f325cea5a419/src/analyze/analyze-verify-util.c#L258-L260

But like I said, I'm not a systemd contributor. I've only given the code a cursory glance. Maybe there's some way to query the `Manager` about detected cyclical dependencies or something...
