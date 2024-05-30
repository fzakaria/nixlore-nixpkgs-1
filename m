From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize on specific JDK Versions
Date: Thu, 30 May 2024 08:58:31 +0000
Message-ID: <313211.c2139085585@nixpkgs.nixlore.dev>
In-Reply-To: <313211@nixpkgs.nixlore.dev>
References: <313211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313211#issuecomment-2139085585
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rationale here is that the maintainer of a package that depends on `jdkXX` should be responsible for updating the version manually. This approach avoids mass rebuilds and potential breakage of dependent packages when we want to update the `jdk` to a newer version.

On the topic of recommending an LTS version, this gives more time to maintainers to test the new JDK version. Additionally, if a package depends on an LTS version that becomes EOL, it's a strong indicator that the package isn't maintained anymore and probably should be removed.

My main goal is to be able to quickly update the JDK to the latest version without much burden. I want to avoid cases like #273811, where we had an EOL JDK for too long, probably because we were afraid of mass rebuilds and breaking dependent packages.

However, you also made a valid point. If we decide that the policy is to update the JDK, accepting that some breakage might occur, and fixing that falls on the responsibility of the dependent packages' maintainers (not the JDK maintainers), that's also acceptable.

Let me know your thoughts. In any case, once we agree on a policy, we should document it and start enforcing it.
