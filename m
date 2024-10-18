From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.mkOptions: allow arbitrary option metadata
Date: Fri, 18 Oct 2024 10:19:57 +0000
Message-ID: <341199.c2422096076@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199#issuecomment-2422096076
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I have two motivations for doing this:

- [ ] Performance / houskeeping of the hot path of options.
- [ ] Dumping ground for adding metadata downstream and upstream. (please don't start the old discussion whether all features must be developed upstream - I think it is a good property to offer the flexibility).

My concrete scenario:

I have a set of predefined frontend components (input fields, field arrays, ...).
I can then dump the whole `option` tree with a function similar to the one that generates our documentation to dynamically build a frontend for the module.

I want the author of a module to define options with added information for rendering and appearance.
Because the option itself does only have a limited set of attributes and they cannot be chosen independently. This causes a tight coupling between the rendering and the module options evaluation and validation. I think decoupling is a good thing here, because not all properties of an option can be translated into appearance properties. In fact for good user-experience most of the time additional handcrafted information is needed. The additional information should probable be of a free-form because it might get very hard to impossible to find a generic abstraction over all rendering use-cases. 
I could introduce a custom mkOption function in that downstream project but that would make those modules less portable, and potentially cause confusion.

```nix

JobWhenToRun = lib.mkOption {
      type = lib.types.str;
      meta.renderer = ''DateTime"
      meta.minDate = "now"
      ....
};
```
