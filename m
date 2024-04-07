From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/test-driver: Add Junit XML report creation
Date: Sun, 07 Apr 2024 07:40:17 +0000
Message-ID: <301772.c2041352878@nixpkgs.nixlore.dev>
In-Reply-To: <301772@nixpkgs.nixlore.dev>
References: <301772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301772#issuecomment-2041352878
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we emailed about this topic, i suggested an implementation that follows the composite pattern. I apologize if we had a misunderstanding as this could be the result of me expressing myself clumsily, but the code in this PR does not really reflect the discussion from my perspective.

The concrete steps to follow the pattern, that is best to extend in the future, would be:

1. Create an abstract logger class
2. Implement the original logger in terms of this interface
3. Create an XML logger in terms of this interface
4. Create a composite logger in terms of this interface. This logger would simply keep a list of loggers and forward everything it gets to those
5. The test driver composes random combinations of loggers inside the composite logger, led by command line parameters

This has the following advantages:

- The logger class does not even have to know what XML is
- Because of this, the test driver would not need to include xml libs by default and additional supported loggers can be defined *after* the original logger implementation, as well as in different files/projects
  - Including XML alone does not hurt. Right now. But with these code changes we open the door towards more different logger implementations, and I'd like to make this easy to extend for other users who have different logging requirements.
- We can have a future where companies who use the test driver, implement their private logger implementations at home and simply inject them without the upstream implementation knowing about it.

This is a bunch of work for just getting XML-structured logs in, i see that, but there's always a bit of investment when extending something for the first time.
Please also note that there are good and configurable/composable production logging frameworks in Python that already implement this logic. We might be duplicating this work with this effort, so we should have a little bit of analysis what existing library should be reused for this.
