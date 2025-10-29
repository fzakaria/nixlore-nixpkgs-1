From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Wed, 29 Oct 2025 14:13:08 +0000
Message-ID: <422272.c3461769762@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3461769762
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think to move forward with this PR we need to acknowledge the stability guarantees of `lib`

Before:
- Recursive `either` types work fine
- Their options are skipped in documentation (because `either` lacks `getSubOptions`)
- Users have no way to know this is "wrong"

After
- These same types now cause infinite recursion during doc generation -> very hard to debug
- This affects all downstream users (home-manager, nix-darwin, private configs) who may have recursive types

`lib` has strong stability guarantees. A change that causes previously-working code to fail is a breaking change. 
The fact that these types were never documented doesn't make them broken; It means they worked within the system's limitations.

To respect `lib`'s stability guarantees, we must consider at least:

- Recursion detection/limitation in `optionAttrSetToDocList` 
   - Add depth limit or cycle detection
   - Throw clear error: `"Recursion limit reached at 'path.to.option'. Add 'visible = \"shallow\"' to prevent infinite option tree."` (or similar)
   - This prevents hard-to-debug infinite recursions
   
Or/and:

- Proper support for recursive types. (Can be a follow up)
 
You wrote:
> those users shouldn't be surprised when it breaks

But they will be surprised:

- `visible = "shallow"` is not documented as a requirement for recursive submodules
- The module system doesn't warn/trace about recursive types anywhere.
- Many users don't build documentation regularly and will discover this later. Likewise finding this PR and applying the correct fix when getting an `infinite recursion` is pretty hard.
- Downstream projects (home-manager, nix-darwin, private configs) will break without any warnings

As said: at minimum, this PR should include:

- Recursion limit in `optionAttrSetToDocList` with clear error message

Without these safeguards, this PR violates `lib`'s stability guarantees and will cause surprise breakage in the ecosystem.

---

**This is a blocker for merging**

Can you add a recursion depth check to `optionAttrSetToDocList` as part of this PR? That would turn `infinite recursion` into a clear error message which is a much better user experience. We can also possibly catch that with tryEval for backwards compatibility.
