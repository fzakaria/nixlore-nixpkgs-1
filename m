From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: make babashka interpreter and check configurable
Date: Sat, 09 Nov 2024 16:57:28 +0000
Message-ID: <354760.r2425473603@nixpkgs.nixlore.dev>
In-Reply-To: <354760@nixpkgs.nixlore.dev>
References: <354760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354760#pullrequestreview-2425473603
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, I like the idea. It makes a lot of sense to make it configurable. (In fact, I was thinking of creating a similar PR myself. )

I have some comments:

- Regarding passing an empty attribute set: See my suggestion. It would be better to not require an empty attribute set to use the defaults.
- Documentation for check: Since check is now configurable, we could update the documentation to reflect this, including a section explaining how to disable the check (mentioning that passing an empty string `""` disables it).
- I'd keep the doc string for `writeBabashkaBin`. I know that is basically the same as in `writeBabashka`, but then we can see it on https://noogle.dev/f/pkgs/writers/writeBabashkaBin. Or maybe we can just add a link to `writeBabashka` (but I'm unsure how, I'm not familiar with the doc string format)
- Documentation for wrapped version: With the unwrapped version being the default, it would be helpful to mention in the documentation that using the wrapped version is necessary if dependencies are required. You can provide an example like this dummy script to illustrate this point:
```clojure
(require '[babashka.deps :as deps])
(deps/add-deps '{:deps {medley/medley {:mvn/version "1.3.0"}}})
(require '[medley.core :as m])
(prn (m/index-by :id [{:id 1} {:id 2}]))
```
