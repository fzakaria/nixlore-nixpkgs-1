From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] markdown-oxide: use fetchCargoVendor; use finalAttrs; etc
Date: Sat, 08 Mar 2025 20:44:10 +0000
Message-ID: <388100.c2708481097@nixpkgs.nixlore.dev>
In-Reply-To: <388100@nixpkgs.nixlore.dev>
References: <388100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388100#issuecomment-2708481097
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > every reference that uses it (such as in tag or changelog) updates automatically.
> 
> Only updating the tag in src doesn't make sense. The hash also needs to be updated.

`finalAttrs` makes sense because it automatically updates self-references like the tag when you override the version. Yes, the hash still needs to be updated manually, but the `tag` correctly updates. For example:

![image](https://github.com/user-attachments/assets/9c225984-bb7c-4d5d-acea-bb4adf27ed52)

When using `rec`, self-references like the `rev` are set once when the derivation is defined. So if you override only the version, the `rev` remains unchanged. You must manually update `rev`, as shown here:

![image](https://github.com/user-attachments/assets/999cc311-0e95-434c-a4b1-6331f9c49f3a)
