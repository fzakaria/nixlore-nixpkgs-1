From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Sat, 27 Jul 2024 02:16:36 +0000
Message-ID: <330066.rc1693727910@nixpkgs.nixlore.dev>
In-Reply-To: <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev> <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#discussion_r1693727910
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nixf-tidy.yml b/.github/workflows/check-nixf-tidy.yml
> @@ -0,0 +1,98 @@
> [...]
> +                  def getRange: "file={{}}," + (.lCur|getLCur) + "," + (.rCur|getRCur);
> +                  def getBody: . as $top|(.range|getRange) + ",title="+ .sname + "::" +
> +                    (.message|sub("{}" ; ($top.args.[]|tostring)));
> +                  def getNote: "\n::notice " + (.|getBody);
> +                  def getMessage: "::error " + (.|getBody) + (if (.notes|length)>0 then
> +                    (.notes.[]|getNote) else "" end);
> +                  .[]|getMessage
> +                ' | sed "s|{{}}|$dest|"

```suggestion
                echo "$nixf_report" | jq -r --arg dest "$dest" '
                  def getLCur: "line=" + (.line+1|tostring) + ",col=" + (.column|tostring);
                  def getRCur: "endLine=" + (.line+1|tostring) + ",endColumn=" + (.column|tostring);
                  def getRange: "file=\($dest)," + (.lCur|getLCur) + "," + (.rCur|getRCur);
                  def getBody: . as $top|(.range|getRange) + ",title="+ .sname + "::" +
                    (.message|sub("{}" ; ($top.args.[]|tostring)));
                  def getNote: "\n::notice " + (.|getBody);
                  def getMessage: "::error " + (.|getBody) + (if (.notes|length)>0 then
                    (.notes.[]|getNote) else "" end);
                  .[]|getMessage
                '
```
